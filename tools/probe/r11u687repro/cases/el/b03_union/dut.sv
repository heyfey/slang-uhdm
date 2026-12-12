module top(input logic [1:0] i, output logic [3:0] o);
  typedef union packed {logic [1:0] a; logic [1:0] b;} e_t;
  always_comb begin
    e_t [1:0] v;
    v = i;
    o = v;
  end
endmodule
