module basic_gate_tb();

reg a,b;
wire xnot,xand,xxor,xxxxor,xxnor;

basic_gate uut(a,b,xnot,xand,xxor,xxxor,xxnor);

initial begin
    $monitor("time = %d,a = %d,b = %d,xnot = %b,xxor = %d,xxxor = %d",$time,a,b,xnot,xand,xxor,xxxor,xxnor);

    a = 1'b0; b = 0; 
    #10 a = 1; b = 0;
    #10 a = 1; b = 1;
    #10 a = 0; b = 1;
end
endmodule