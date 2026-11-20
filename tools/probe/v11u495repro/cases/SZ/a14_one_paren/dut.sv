module a14_one_paren #(parameter int ONE = 1, parameter int P = 3) ();
  logic [3:0] a [ONE];
  logic [3:0] b [(4)];
  logic [3:0] c [(P)];
  logic [3:0] d [P > 2 ? 5 : 6];
  logic [3:0] e [-(-P)];
  logic [3:0] f [P'(2)];
endmodule
