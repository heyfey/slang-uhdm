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
module c import p::*; #(parameter part_info_t Info = PartInfoDefault) (input logic [Info.size*8-1:0] d, output logic [Info.size*8-1:0] q);
  assign q = d;
endmodule
module dut import p::*; (input logic [63:0] d, output logic [63:0] q);
  for (genvar k = 0; k < NumPart; k++) begin : g
    if (PartInfo[k].variant == Unbuffered) begin : gu
      assign q[PartInfo[k].offset*8 +: PartInfo[k].size*8] = d[PartInfo[k].offset*8 +: PartInfo[k].size*8];
    end else if (PartInfo[k].variant == Buffered) begin : gb
      c #(.Info(PartInfo[k])) u (.d(d[PartInfo[k].offset*8 +: PartInfo[k].size*8]), .q(q[PartInfo[k].offset*8 +: PartInfo[k].size*8]));
    end
  end
endmodule
