interface oh #(parameter int WIDTH = 2);
  if (WIDTH > 2) begin : g
    localparam int HALF = WIDTH / 2;
    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] bits);
      return bits ^ {WIDTH{1'b1}};
    endfunction
  end
  else begin : g
    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] bits);
      return bits;
    endfunction
  end
  function automatic logic [WIDTH-1:0] to(logic [WIDTH-1:0] bits);
    return g.f(bits);
  endfunction
endinterface
module top(input logic [3:0] a, output logic [3:0] y, output logic [1:0] z);
  oh #(4) o4();
  oh #(2) o2();
  assign y = o4.to(a);
  assign z = o2.to(a[1:0]);
endmodule
