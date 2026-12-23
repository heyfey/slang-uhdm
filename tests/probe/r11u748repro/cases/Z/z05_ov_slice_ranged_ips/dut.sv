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
module c import p::*; #(parameter part_info_t Info = PartInfoDefault, parameter logic [Info.size*8-1:0] D = '0) (output logic [Info.size*8-1:0] q);
  assign q = D;
endmodule
module dut import p::*; #(parameter logic [199:0] W = 200'h123456789abcdef) (output logic [63:0] o);
  c #(.Info(PartInfo[1]), .D(W[PartInfo[1].offset*8 +: PartInfo[1].size*8])) u (.q(o[PartInfo[1].offset*8 +: PartInfo[1].size*8]));
endmodule
