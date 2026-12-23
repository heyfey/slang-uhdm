module ch #(parameter N = 2)(input logic [7:0] a, output logic [7:0] q [0:N-1], output logic [7:0] o);
  logic [7:0] v [0:N-1];
  var logic [7:0] w [0:N-1];
  wire [7:0] n [0:N-1];
  logic [7:0] k [0:3];
  logic [7:0] r [0:3];
  assign v = '{default: 8'h10};
  assign w = '{0: 8'h20, default: 8'h30};
  assign n = '{default: 8'h40};
  assign q = '{default: 8'h50};
  assign k = '{8'h1, 8'h2, 8'h3, 8'h4};
  assign r = '{4{8'h60}};
  assign o = v[0] ^ w[1] ^ n[0] ^ k[2] ^ r[3] ^ a;
endmodule
module top(input logic [7:0] a, output logic [7:0] q0 [0:1], output logic [7:0] q1 [0:2],
           output logic [7:0] o0, output logic [7:0] o1, output logic [7:0] g [0:1]);
  ch c0(.a(a), .q(q0), .o(o0));
  ch #(.N(3)) c1(.a(a), .q(q1), .o(o1));
  for (genvar i = 0; i < 2; i++) begin : gl
    logic [7:0] t [0:1];
    assign t = '{default: 8'h70};
    assign g[i] = t[i];
  end
endmodule
