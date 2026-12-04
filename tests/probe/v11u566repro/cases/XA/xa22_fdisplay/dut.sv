module top;
  int fd, a;
  function automatic void show(int v);
    $display(, v);
    $write(, , v);
  endfunction
  initial begin
    $fdisplay(fd, , a);
    show(a);
  end
endmodule
