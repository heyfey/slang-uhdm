package p;
  typedef struct packed { logic [3:0] offset; logic [3:0] size; } part_info_t;
  parameter part_info_t [1:0] PartInfo = '{
    '{offset: 4'd6, size: 4'd2},
    '{offset: 4'd2, size: 4'd4}
  };
endpackage
module c import p::*; #(parameter int W = 8) (output logic [7:0] q);
  assign q = W;
endmodule
module e import p::*; #(parameter int V = 3) (output logic [7:0] q);
  assign q = V;
endmodule
module dut import p::*; (output logic [7:0] q, output logic [7:0] q2);
  c u (.q);
  e v (.q(q2));
endmodule
