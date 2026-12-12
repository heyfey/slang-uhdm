module sub(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  always_comb begin
    e_t [1:0] v;
    v = i;
    o = v;
  end
endmodule
module top(input logic [1:0] i, output logic [3:0] o1, o2);
  sub u1(.i(i), .o(o1));
  sub u2(.i(i), .o(o2));
endmodule
