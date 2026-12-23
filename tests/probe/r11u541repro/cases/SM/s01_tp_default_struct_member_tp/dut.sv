// rank 33 (struct_member_typeparam_array): a type parameter whose default is an anonymous
// packed struct with a member typed by ANOTHER type parameter carrying packed dims.
package p;
  typedef struct packed { logic [7:0] payload; logic valid; } entry_t;
endpackage
module dut #(
    parameter type entry_t = p::entry_t,
    parameter int unsigned N = 4,
    localparam type bundle_t = struct packed { logic [3:0] hdr; entry_t [N-1:0] arr; }
) (input logic [3:0] hdr_i, input entry_t [N-1:0] arr_i, output bundle_t bundle_o);
  assign bundle_o.hdr = hdr_i;
  assign bundle_o.arr = arr_i;
endmodule
