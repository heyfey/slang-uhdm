interface bus;
  logic d;
  (* k = "v" *) function automatic logic f(input logic x);
    return ~x;
  endfunction
endinterface
module top;
  bus b();
endmodule
