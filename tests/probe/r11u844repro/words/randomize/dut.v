module m_net(output o);
  wire randomize;
  assign randomize = 1'b1;
  assign o = randomize;
endmodule
module m_var(output reg o);
  reg randomize;
  initial begin
    randomize = 1'b0;
    o = randomize;
  end
endmodule
module m_port(input randomize, output o);
  assign o = randomize;
endmodule
module m_param(output [3:0] o);
  parameter randomize = 4'd3;
  assign o = randomize;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub randomize(.o(o));
endmodule
module randomize(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  randomize u(.o(o));
endmodule
module m_func(output o);
  function randomize;
    input a;
    randomize = a;
  endfunction
  assign o = randomize(1'b1);
endmodule
module m_task(output reg o);
  task randomize;
    output x;
    x = 1'b1;
  endtask
  initial randomize(o);
endmodule
module m_genvar(output [1:0] o);
  genvar randomize;
  generate
    for (randomize = 0; randomize < 2; randomize = randomize + 1) begin : g
      assign o[randomize] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : randomize
    o = 1'b1;
  end
endmodule
