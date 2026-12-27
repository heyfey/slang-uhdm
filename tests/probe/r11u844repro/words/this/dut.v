module m_port(input this, output o);
  assign o = this;
endmodule
module m_param(output [3:0] o);
  parameter this = 4'd3;
  assign o = this;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub this(.o(o));
endmodule
module this(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  this u(.o(o));
endmodule
module m_func(output o);
  function this;
    input a;
    this = a;
  endfunction
  assign o = this(1'b1);
endmodule
module m_task(output reg o);
  task this;
    output x;
    x = 1'b1;
  endtask
  initial this(o);
endmodule
module m_genvar(output [1:0] o);
  genvar this;
  generate
    for (this = 0; this < 2; this = this + 1) begin : g
      assign o[this] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : this
    o = 1'b1;
  end
endmodule
