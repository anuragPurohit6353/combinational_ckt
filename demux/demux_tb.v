module demux_tb();
reg I;
reg [1:0]sel;
wire [3:0]y;

demux4x1 dut(.Y(y),.sel(sel),.I(I));

initial begin
 $monitor("time = %d, Sel = %b, Y = %d",$time,sel,y);
 I = 1'b1;
 sel = 2'b10;
 #10 sel = 2'b10;
 #10 sel = 2'b01;
 #100 $finish;
end
endmodule
