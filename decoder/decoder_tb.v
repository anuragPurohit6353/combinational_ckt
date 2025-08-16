module decoder_tb();
reg en;
reg [2:0]in;
wire [7:0]out;

decoder uut(.en(en),.in(in),.out(out));

initial begin

    $monitor("TIme = %d , In = %d , Out = %d EN = %d",$time,in,out,en);
    en = 0 ;
    in = 3'b010;
    #10 en = 1;
    #10 in = 3'b001;
    #10 in = 3'b010;
    #10 in = 3'b110;
    #10 in = 3'b110;
end
endmodule