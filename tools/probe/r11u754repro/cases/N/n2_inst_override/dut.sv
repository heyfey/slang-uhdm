typedef struct packed {
  logic [1:0] a;
  logic [1:0] b;
} s_t;
interface sel #(
  parameter int WIDTH = 8,
  parameter type DATA_TYPE = logic [WIDTH-1:0]
);
  function automatic DATA_TYPE pass(
    DATA_TYPE data
  );
    return data;
  endfunction
endinterface
module top;
  sel #(.DATA_TYPE(s_t)) u();
  s_t y;
  assign y = u.pass('0);
endmodule
