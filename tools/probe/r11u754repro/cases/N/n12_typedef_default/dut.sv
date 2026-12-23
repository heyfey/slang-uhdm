typedef struct packed {
  logic [1:0] a;
  logic [1:0] b;
} s_t;
interface sel #(
  parameter type DATA_TYPE = s_t
);
  function automatic int pass(
    DATA_TYPE a
  );
    return 0;
  endfunction
endinterface
module top;
  sel u();
endmodule
