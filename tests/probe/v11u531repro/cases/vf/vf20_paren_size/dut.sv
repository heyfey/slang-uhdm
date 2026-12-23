module top #(parameter int unsigned R = 2) (input logic [31:0] d, output logic [31:0] o);
  task automatic t(input logic [31:0] x, output logic [31:0] y);
    logic [7:0] p [(R)];
    p[0] = x; p[1] = x;
    y = p[0] ^ p[1];
  endtask
  always_comb t(d, o);
endmodule
