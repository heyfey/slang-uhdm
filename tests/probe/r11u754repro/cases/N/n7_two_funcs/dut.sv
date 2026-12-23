interface sel #(
  parameter int WIDTH = 8,
  parameter type DATA_TYPE = logic [WIDTH-1:0]
);
  function automatic DATA_TYPE pass(
    DATA_TYPE data
  );
    return data;
  endfunction
  function automatic DATA_TYPE pass2(
    DATA_TYPE data
  );
    return data;
  endfunction
endinterface
module top;
  sel #(.WIDTH(4)) u();
endmodule
