module sign_block(
    input [14:0] immediate_dec, 
    output [31:0] immediate_ext
);

assign immediate_ext={{17{immediate_dec[14]}},immediate_dec};
endmodule