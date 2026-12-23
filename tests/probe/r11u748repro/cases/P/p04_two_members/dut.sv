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
module c import p::*; #(parameter part_info_t Info = PartInfoDefault) (output logic [Info.size-1:0] q, output logic [Info.offset-1:0] r);
  assign q = '0;
  assign r = '0;
endmodule
module dut import p::*; (output logic [3:0] q, output logic [1:0] r);
  c #(.Info(PartInfo[1])) u (.q, .r);
endmodule
