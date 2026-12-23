interface types_if;
  typedef logic [11:0] len_t;
  typedef logic [31:0] addr_t;
  typedef logic [7:0]  burst_t;
endinterface
module aa(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] v);
    return ~v;
  endfunction
  assign y = f(a);
endmodule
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
module top(input logic [3:0] a, output logic [3:0] y);
  types_if ti();
  aa u(a, y);
endmodule
