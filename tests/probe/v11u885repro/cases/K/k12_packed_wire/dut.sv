typedef struct packed {logic [3:0] a;} st_t;
typedef enum logic [3:0] {A = 4'd1, B = 4'd2} e_t;
module top(input [3:0] i, output [3:0] o);
  (* keep = 1 *) wire [1:0][3:0] r = 8'h12;
  assign o = i;
endmodule
