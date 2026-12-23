interface types_if;
  typedef logic [11:0] len_t;
  typedef logic [31:0] addr_t;
  typedef logic [7:0]  burst_t;
endinterface
interface u_if #(
  parameter int DATA_WIDTH = 32
)(
  types_if types
);
  typedef types.len_t   len_t;
  typedef types.addr_t  addr_t;
  typedef types.burst_t burst_t;
  localparam int BYTE_WIDTH = DATA_WIDTH / 8;
  localparam int SHIFT_SIZE = $clog2(BYTE_WIDTH);
  function automatic burst_t calc(
    len_t  byte_length,
    addr_t address
  );
    len_t   offset;
    burst_t burst_length;
    offset       = len_t'(address[SHIFT_SIZE-1:0]);
    burst_length = burst_t'(
      (byte_length + offset + burst_t'(BYTE_WIDTH - 1)) >> SHIFT_SIZE
    );
    return burst_length;
  endfunction
endinterface
module chk(types_if types, input logic [11:0] l, input logic [31:0] a, output logic [7:0] b);
  u_if u_utils(types);
  assign b = u_utils.calc(l, a);
endmodule
module top(input logic [11:0] l, input logic [31:0] a, output logic [7:0] b);
  types_if ti();
  chk c(ti, l, a, b);
endmodule
