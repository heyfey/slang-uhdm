package p;
  typedef enum logic [1:0] { Unbuffered, Buffered } part_variant_e;
  typedef struct packed { part_variant_e variant; logic [11:0] offset; logic [11:0] size; } part_info_t;
  parameter part_info_t PartInfoDefault = '{variant: Unbuffered, offset: 12'd0, size: 12'd1};
  parameter int NumPart = 3;
  parameter part_info_t [NumPart-1:0] PartInfo = '{
    '{variant: Buffered,   offset: 12'd6, size: 12'd2},
    '{variant: Buffered,   offset: 12'd2, size: 12'd4},
    '{variant: Unbuffered, offset: 12'd0, size: 12'd2}
  };
endpackage
module c import p::*; #(parameter part_info_t Info = PartInfoDefault) (output logic [Info.size*8-1:0] q);
  assign q = '1;
endmodule
module dut import p::*; (output logic [63:0] w);
  for (genvar k = 1; k < 3; k++) begin : g
    c #(.Info(PartInfo[k])) u (.q(w[PartInfo[k].offset*8 +: PartInfo[k].size*8]));
  end
endmodule
