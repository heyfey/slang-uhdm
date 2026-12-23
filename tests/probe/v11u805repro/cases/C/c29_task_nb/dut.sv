module dut(input logic clk, input logic [7:0] din, input logic [3:0] sel, output logic [11:0] res);
  typedef struct packed { logic [5:0] hi; logic [5:0] lo; } rec_t;
  rec_t q0;
  task automatic tk(rec_t src, logic [7:0] dv);
    q0 <= src;
    q0.hi <= dv[5:0];
  endtask
  always_ff @(posedge clk) tk({din, sel}, din);
  assign res = q0;
endmodule
