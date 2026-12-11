package pk;
  typedef struct packed { logic [1:0] hi; logic [1:0] lo; } pr_t;
  parameter pr_t SPAT = '{hi: 2'b01, lo: 2'b10};
  parameter bit [3:0] PLIT = 4'b0110;
endpackage
module sub #(parameter bit [3:0] WV = 4'b1010) (output wire [3:0] q);
  for (genvar k = 0; k < 4; k++) begin : gb
    assign q[k] = WV[k];
  end
endmodule
module dut #(parameter bit [3:0] PM = 4'b0110) (output wire [3:0] q);
  localparam bit [3:0] LM = 4'b0110;
  sub #(.WV({2'b01, 2'b10})) u_s (.q(q));
endmodule
