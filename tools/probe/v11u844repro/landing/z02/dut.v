module byte(input [3:0] type, output [3:0] new);
  parameter expect = 1;
  function [3:0] bit;
    input [3:0] logic;
    begin
      bit = logic + expect;
    end
  endfunction
  task do;
    input ref;
    output var;
    begin
      var = ~ref;
    end
  endtask
  assign new = bit(type);
endmodule
module y02(input [3:0] a, output [3:0] b, output [3:0] c, output d);
  wire [3:0] context;
  byte #(.expect(3)) soft(.type(a), .new(context));
  byte global(a, c);
  defparam global.expect = 2;
  assign b = context | soft.new;
  reg final;
  always @(a) final = soft.type[0];
  assign d = final;
endmodule
