import Link from "next/link";
import { levelName, type TaskGroup } from "@/lib/task-groups";

export function TaskGroupCard({ group, isNew = false }: { group: TaskGroup; isNew?: boolean }) {
  const { paper, topic, parts } = group;
  const multi = parts.length > 1;
  return (
    <Link className="task-row task-group-card" href={`/feladatok/${group.firstId}`}>
      <div style={{ minWidth: 0 }}>
        <div className="task-title">
          {group.number}. {group.title}
          {isNew && <span className="pill pill-green" style={{ marginLeft: 8 }}>Új</span>}
        </div>
        {group.preview && <p className="task-preview">{group.preview}</p>}
        {topic?.develops && (
          <p className="task-focus">
            <strong>Fejleszti:</strong> {topic.develops}.{" "}
            {topic.checks && <><strong>Ellenőrzi:</strong> {topic.checks}.</>}
          </p>
        )}
        <div className="task-meta">
          <span>{paper?.year ?? "Gyakorlás"}</span><span>·</span>
          <span>{levelName(paper)}</span>
          {topic && <><span>·</span><span>{topic.name}</span></>}
          <span>·</span><span>{group.points} pont</span>
          {multi && <><span>·</span><span>{parts.length} rész ({parts.map(p => p.label).join(", ")})</span></>}
        </div>
      </div>
      <span className="pill">{multi ? "Megnyitás →" : "Feladat megnyitása →"}</span>
    </Link>
  );
}
