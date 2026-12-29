// REORD (Verilator t_trace_packed_struct): an unpacked localparam array of a
// packed struct written as a nested pattern; vpiReordered ours only
module top(output [31:0] o);
  typedef struct packed {
    logic [2:0][31:0] a;
  } t;
  localparam t v[1:0] = '{
    '{'{32'h10000002, 32'h10000001, 32'h10000000}},
    '{'{32'h20000002, 32'h20000001, 32'h20000000}}
  };
  assign o = v[0].a[1];
endmodule
