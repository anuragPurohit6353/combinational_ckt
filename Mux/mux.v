module mux8x1(y,sel,I);
input [7:0]I;
input [2:0]sel;
output y;

//assign y = I[sel];

always@(I or sel)
begin
    case (sel)
            3'b000 : y = I[0];
            3'b010 : y = I[1];
            3'b001 : y = I[2];
            3'b011 : y = I[3];
            3'b100 : y = I[4];
            3'b101 : y = I[5];
            3'b110 : y = I[6];
            3'b111 : y = I[7];
    endcase
end
endmodule


// assign y = sel[0] ? (sel [0] ? sel[1] ? a : b) 