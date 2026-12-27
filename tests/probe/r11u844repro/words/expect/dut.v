module m_net(output o);
  wire expect;
  assign expect = 1'b1;
  assign o = expect;
endmodule
module m_var(output reg o);
  reg expect;
  initial begin
    expect = 1'b0;
    o = expect;
  end
endmodule
module m_port(input expect, output o);
  assign o = expect;
endmodule
module m_param(output [3:0] o);
  parameter expect = 4'd3;
  assign o = expect;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub expect(.o(o));
endmodule
module expect(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  expect u(.o(o));
endmodule
module m_func(output o);
  function expect;
    input a;
    expect = a;
  endfunction
  assign o = expect(1'b1);
endmodule
module m_task(output reg o);
  task expect;
    output x;
    x = 1'b1;
  endtask
  initial expect(o);
endmodule
module m_genvar(output [1:0] o);
  genvar expect;
  generate
    for (expect = 0; expect < 2; expect = expect + 1) begin : g
      assign o[expect] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : expect
    o = 1'b1;
  end
endmodule
