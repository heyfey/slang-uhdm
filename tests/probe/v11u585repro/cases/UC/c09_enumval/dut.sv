module top(output wire [31:0] o);
typedef enum logic [3:0] {A0=3, A1=5} e_t;
assign o = $unsigned({A1, 4'h3});
endmodule
