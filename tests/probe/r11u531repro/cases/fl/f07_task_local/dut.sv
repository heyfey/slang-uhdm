module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  task automatic t(input logic [31:0] x, output logic [31:0] y);
    int unsigned p [R];
    for (int i = 0; i < R; i++) p[i] = x + i;
    y = p[0] ^ p[1];
  endtask
  always_comb t(d, o);
endmodule
