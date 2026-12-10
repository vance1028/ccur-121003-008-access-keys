`timescale 1ns/1ps
// 独立的外设或引脚刺激，供查看来件的实际时序。
module pin_tb;
parameter BOUNDARY=0;
initial begin
    $dumpfile("build/pins.vcd");
    $dumpvars(0,pin_tb);
end
reg clk=0;
reg [2:0] row=0;
reg [5:0] columns=0;
reg [5:0] desired;
always #5 clk=~clk;
always @(row) begin
    if(row==0) desired=BOUNDARY?6'b000011:6'b000001;
    else if(row==1) desired=BOUNDARY?6'b000011:6'b000000;
    else desired=0;
    columns<=#62 desired;
end
integer r;
initial begin
    #1; row=5;#20;
    for(r=0;r<6;r=r+1) begin
        @(negedge clk);row=r;
        #40;$display("EARLY_ROW t=%0t row=%0d value=%b",$time,row,columns);
        #75;$display("SETTLED_ROW t=%0t row=%0d value=%b",$time,row,columns);
    end
    #10;$finish;
end
endmodule
