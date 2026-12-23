module a08_sub #(parameter int P = 3) (
  input  wire  [3:0] iw [P],
  output logic [3:0] ol [P],
  input  logic [3:0] il [P+1]
);
  tri   [3:0] t [P];
  wor         r [P];
  assign ol = iw;
endmodule
module a08_nets_ports ();
  wire [3:0] x [3];
  logic [3:0] y [3];
  logic [3:0] z [4];
  a08_sub u (.iw(x), .ol(y), .il(z));
endmodule
