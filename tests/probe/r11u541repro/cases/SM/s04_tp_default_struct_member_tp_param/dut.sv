// rank 33: parameter (not localparam) struct default, member `entry_t [N-1:0]`.
module dut #(
    parameter type entry_t = logic [8:0],
    parameter int unsigned N = 4,
    parameter type bundle_t = struct packed { logic [3:0] hdr; entry_t [N-1:0] arr; }
) (input bundle_t b, output logic [3:0] o);
  assign o = b.hdr;
endmodule
