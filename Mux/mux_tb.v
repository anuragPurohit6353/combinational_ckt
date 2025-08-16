module mux_tb();
reg [7:0]I;
reg [2:0]sel;
wire y;

mux8x1 dut(.y(y),.sel(sel),.I(I));

initial begin
 $monitor("time = %d, Sel = %b, Y = %d",$time,sel,y);
 I = 8'b00100011;
 sel = 3'b010;  
 #10 sel = 3'b110;
 #10 sel = 3'b101;
 $finish;
end
endmodule
