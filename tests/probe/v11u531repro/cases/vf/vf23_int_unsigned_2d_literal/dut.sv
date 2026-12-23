module top (input logic [31:0] d, output logic [31:0] o);
  task automatic t(input logic [31:0] x, output logic [31:0] y);
    int unsigned p [2][3];
    p[0][0] = x; p[1][2] = x;
    y = p[0][0] ^ p[1][2];
  endtask
  always_comb t(d, o);
endmodule
