# Ruby Sinatra habit app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-habit-123"

ITEMS = []

get "/habits" do
  ITEMS.join("\n")
end

post "/habits" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
