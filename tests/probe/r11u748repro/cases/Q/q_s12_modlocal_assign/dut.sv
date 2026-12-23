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
module c import p::*; #(parameter part_info_t Info = PartInfoDefault) (input logic [31:0] d, output logic [11:0] q);
  assign q = Info.size;
endmodule
module dut import p::*; (input logic [63:0] d, output logic [63:0] q);
  localparam part_info_t [1:0] Loc = '{'{variant: Buffered, offset: 12'd1, size: 12'd2}, '{variant: Buffered, offset: 12'd3, size: 12'd1}};
  c #(.Info(Loc[1])) u (.d(d[31:0]), .q(q[11:0]));
endmodule
