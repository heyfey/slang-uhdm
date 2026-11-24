module top(input logic [1:0] sel, output logic [7:0] o);
  typedef logic [7:0] tab_t [4];
  task automatic get(input logic [1:0] s, output logic [7:0] r);
    tab_t t = '{8'h5, 8'h6, 8'h7, 8'h8};
    r = t[s];
  endtask
  always_comb get(sel, o);
endmodule
