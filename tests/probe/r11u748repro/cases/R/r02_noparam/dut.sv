package p;
  typedef struct packed { logic [3:0] offset; logic [3:0] size; } part_info_t;
  parameter part_info_t [1:0] PartInfo = '{
    '{offset: 4'd6, size: 4'd2},
    '{offset: 4'd2, size: 4'd4}
  };
endpackage
module c import p::*; (output logic [7:0] q);
  assign q = 8;
endmodule
module dut import p::*; (output logic [7:0] q);
  c u (.q);
endmodule
