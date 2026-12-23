package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  for (genvar gi = 0; gi < 1; gi++) begin : gg
    logic [7:C.lo] x;
    assign x = 0;
  end
  assign o = gg[0].x[7];
endmodule
