module top(input logic [7:0] a, output logic [7:0] o);
  parameter P = 1;
  assign o = a & f();
  function automatic logic [7:0] f();
    logic [7:0] t;
    t = 8'd3;
    begin : inner
      logic [7:0] u;
      u = 8'd5;
      t = t | u;
    end
    return t;
  endfunction
endmodule
