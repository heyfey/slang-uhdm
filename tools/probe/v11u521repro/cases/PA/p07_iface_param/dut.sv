interface ifc #(parameter P = 1);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam R = P * 2;
  localparam L = f(R);
  logic [31:0] v;
  assign v = L;
endinterface
module dut(output [31:0] y);
  ifc #(.P(5)) i();
  assign y = i.v;
endmodule
