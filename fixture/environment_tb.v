`timescale 1ns/1ps
// 外部板卡约束的独立线路刺激。
module environment_tb;
parameter BOUNDARY=0;
initial begin
    $dumpfile("build/environment.vcd");
    $dumpvars(0,environment_tb);
end
reg clk=0;
reg [2:0] row=0;
reg [5:0] columns=0, driven=0;
reg host_ready=1;
integer scan=0, r=0;
always #5 clk=~clk;
always @(row or scan) begin
    if (row==4 && scan>=2) driven=6'b100000;
    else if (row<=1 && BOUNDARY && scan>=1) driven=6'b000011;
    else if (row==0) driven=6'b000001;
    else driven=0;
    columns<=#75 driven;
end
initial begin
    for(scan=0;scan<5;scan=scan+1) begin
        host_ready=!(BOUNDARY && scan>=1 && scan<4);
        for(r=0;r<6;r=r+1)begin
            @(negedge clk);row=r;
            #115;
            if(row==0||row==1||row==4)$display("KEY_PEER scan=%0d row=%0d columns=%b host_ready=%b",scan,row,columns,host_ready);
        end
    end
    $finish;
end
endmodule
