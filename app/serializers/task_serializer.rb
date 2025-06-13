class TaskSerializer
  include JSONAPI::Serializer
  attributes :id, :title, :description, :priority, :due_date, :status, :reminder, :created_at, :updated_at
end
