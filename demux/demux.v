module demux4x1(I,sel,Y) ;

input I;
input [1:0]sel;
output reg [3:0]Y;

always@(I or sel) 
begin
    Y = 4'b0000;
    if ( sel == 2'b00 ) Y[0] = I;
    else if( sel == 2'b01 ) Y[1] = I;
    else if( sel == 2'b10 ) Y[2] = I;
    else if( sel == 2'b11 ) Y[3] = I;
end

endmodule