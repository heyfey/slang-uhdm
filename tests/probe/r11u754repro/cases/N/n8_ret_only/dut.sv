interface sel #(
  parameter int WIDTH = 8,
  parameter type DATA_TYPE = logic [WIDTH-1:0]
);
  function automatic DATA_TYPE zero(
    int k
  );
    return '0;
  endfunction
endinterface
module top;
  sel #(.WIDTH(4)) u();
endmodule
