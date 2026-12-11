module m #(parameter [1:0][3:0] P = 8'h00,
           parameter [0:1][0:3] Q = 8'h00,
           parameter [2:0][1:0][3:0] R = 24'h0,
           parameter signed [1:0][3:0] S = 8'sh00,
           parameter [1:0][3:0] D = {4'h1, 4'h2})
          (output logic [7:0] o);
  localparam [1:0][3:0] L = {4'h3, 4'h4};
  assign o = P ^ Q ^ S ^ D ^ L ^ R[0];
endmodule
module top(output logic [7:0] o0, output logic [7:0] o1);
  m u0(.o(o0));
  m #(.P(8'h12), .Q({4'h3, 4'h4}), .R(24'h123456)) u1(.o(o1));
endmodule
