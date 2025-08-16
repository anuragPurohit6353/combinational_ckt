//encoder 8X3
module encoder(input en,input [7:0]I,output [2:0]Y);
reg [2:0]Y;
// it is convert a line 2^n to n 
always@(*)
begin
    if(en) begin
        case (I)
           8'b0000_0001 : Y = 3'b001; 
           8'b0000_001X : Y = 3'b010; 
           8'b0000_01XX : Y = 3'b011; 
           8'b0000_1XXX : Y = 3'b100; 
           8'b0001_XXXX : Y = 3'b101; 
           8'b001X_XXXX : Y = 3'b110; 
           8'b01XX_XXXX : Y = 3'b111; 
           8'b1XXX_XXXX : Y = 3'b000; 
        default: Y = 3'bXXX;
        endcase
    end
    else Y = 3'bXXX;
end

endmodule