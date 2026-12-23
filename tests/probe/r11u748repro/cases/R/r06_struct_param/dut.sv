package p;
  typedef struct packed { logic [3:0] offset; logic [3:0] size; } part_info_t;
  parameter part_info_t PartInfo = '{offset: 4'd6, size: 4'd2};
endpackage
module c import p::*; #(parameter int W = 8) (output logic [7:0] q);
  assign q = W;
endmodule
module dut import p::*; (output logic [7:0] q);
  c u (.q);
endmodule
