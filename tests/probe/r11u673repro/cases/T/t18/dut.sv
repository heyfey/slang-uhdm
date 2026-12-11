package p;
  typedef logic [3:0] pt_t;
endpackage
module top #(parameter type T = logic [11:0]) ();
  typedef bit [7:0] td_t;
  typedef enum {A, B} e_t;
  int i;
  initial begin
    case (type(logic signed [3:0]))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
