module encoder_tb();
reg [7:0]I;
reg en;
wire [2:0]Y;

encoder dut(.en(en),.I(I),.Y(Y));

initial
begin
    $monitor("time = %d, Y = %d",$time,Y);
    en = 0;
    #10 I =  8'b0000_0001;
    #10 en = 1;
    #10 I = 8'b0010_0000;
    #10 I = 8'b0110_0000;
    #10 I = 8'b1010_0000;
    #100 $finish;
end

endmodule