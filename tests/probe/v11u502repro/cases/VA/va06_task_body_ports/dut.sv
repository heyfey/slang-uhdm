// v11u502 VA: a task with body-declared input and output ports and array locals.
module top;
  task automatic t;
    input int x;
    output int y;
    int arr [3];
    int q [$];
    begin
      arr[0] = x; q.push_back(x);
      y = arr[0] + q[0];
    end
  endtask
  int r;
  initial t(3, r);
endmodule
