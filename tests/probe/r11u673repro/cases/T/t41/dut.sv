package p;
  typedef logic [3:0] pt_t;
endpackage
module top #(parameter type T = logic [11:0]) ();
  typedef bit [7:0] td_t;
  typedef enum {A, B} e_t;
  typedef struct packed { logic x; logic [2:0] y; } s_t;
  localparam int N = 3;
  int i;
  logic [3:0] a;
  wire [2:0] w;
  s_t sv;
  initial begin
    case (type(p::pt_t))
      type(p::pt_t): ;
      default: $stop;
    endcase
  end
endmodule
