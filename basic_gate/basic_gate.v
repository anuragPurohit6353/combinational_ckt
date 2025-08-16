module basic_gate(a,b,xnot,xand,xxor,xxxor,xxnor);
input a,b;
output xnot,xand,xxor,xxxor,xxnor;

assign znot = ~a;
assign xand = a & b;
assign zor = a | b;
assign xxxor = a ^ b;
assign xxnor = ~(a ^ b);
endmodule