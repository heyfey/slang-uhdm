typedef struct packed {logic [3:0] a;} st_t;
typedef enum logic [3:0] {A = 4'd1, B = 4'd2} e_t;
module sub(input [3:0] i, output [3:0] o);
  (* keep = 1 *) reg [3:0] r = 4'd1;
  assign o = i;
endmodule
module top(input [3:0] i, output [3:0] o);
  sub u1(.i(i), .o(o));
  sub u2(.i(i), .o());
endmodule
